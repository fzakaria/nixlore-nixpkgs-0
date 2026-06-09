From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] curl: fix busy-wait loop in event-based multi-socket processing
Date: Tue, 09 Jun 2026 16:11:24 +0000
Message-ID: <529994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529994
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Apply upstream commit [curl/curl@8b264232](https://github.com/curl/curl/commit/8b26423236357e8376e186235f51a58206aded93) to fix a busy-wait loop in event-based multi-socket processing.

### Problem

The wakeup socketpair events were only consumed via `curl_multi_poll()`/`curl_multi_wait()` but not in event-based processing via `curl_multi_socket()`. This caused a tight infinite loop where `pselect6` would return immediately with stale eventfd descriptors, consuming 100% CPU even when idle.

Reported upstream at:
- https://github.com/curl/curl/issues/21547
- https://github.com/meganz/MEGAcmd/issues/1128
- https://github.com/meganz/MEGAsync/issues/1149

### Fix

The fix adds a `Curl_wakeup_consume()` call in the event-based path, mirroring what's already done in the poll/wait path. The fix has been verified to resolve the 100% CPU usage in MEGAcmd and MEGAsync.

### Testing

- Built curl with the patch successfully
- Tested with megacmd 2.5.2 — CPU usage drops from 100% to idle after the fix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529994
base-commit: 94f781f42decbfdae1223aa3fbe6b5a87d352d94
