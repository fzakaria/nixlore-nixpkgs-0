From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asterisk: 22.8.2 vulnerable to CVE-2026-57191 (unauthenticated PJSIP transport DoS), fixed upstream in 22.10.1
Date: Thu, 23 Jul 2026 18:27:53 +0000
Message-ID: <544954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544954
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

`pkgs.asterisk` (and the `asterisk_22` / `asterisk-lts` aliases) is currently **22.8.2**, which is affected by **CVE-2026-57191** (GHSA-589g-qgf8-m6mx), an **unauthenticated** stack buffer overflow in `res_pjsip_pubsub`. A single crafted MWI `NOTIFY` whose `Message-Account` value exceeds 512 bytes overflows a fixed buffer via an unbounded `sscanf`, corrupting adjacent stack data and **permanently disabling the PJSIP transport** (all SIP functionality) until the process is restarted.

- CVE: CVE-2026-57191
- CVSS: 8.2 (High), CWE-120 / CWE-787
- Authentication required: **No**
- Vulnerable module: `res_pjsip_pubsub`
- Upstream advisory: https://github.com/asterisk/asterisk/security/advisories/GHSA-589g-qgf8-m6mx

### Verification

The vulnerable code is present in the packaged 22.8.2 and fixed by a bounding width specifier in 22.10.1:

```
# res/res_pjsip_pubsub.c @ tag 22.8.2  (packaged, VULNERABLE)
3881:  sscanf(line, "message-account: %s", summary->message_account);

# res/res_pjsip_pubsub.c @ tag 22.10.1 (FIXED)
3889:  sscanf(line, "message-account: %511s", summary->message_account);
```

`summary->message_account` is a 512-byte buffer; the unbounded `%s` is the overflow.

### Affected / fixed versions (standard Asterisk)

- Affected: ≤ 20.20.0, ≤ 21.12.2, ≤ 22.10.0, ≤ 23.4.0
- Fixed: 20.20.1, 21.12.3, **22.10.1**, 23.4.1

`pkgs.asterisk` = 22.8.2 is within the affected range.

### Steps to reproduce

```
$ nix eval nixpkgs#asterisk.version
"22.8.2"
```

An Asterisk instance built from this package and exposing a PJSIP transport is reachable by an unauthenticated `NOTIFY` that triggers the overflow.

### Suggested fix

Bump `pkgs.asterisk` to **22.10.1** (or newer within the branch), and `asterisk_20` to 20.20.1. As a minimal backport, the upstream one-line fix bounds the `sscanf`:

```
substituteInPlace res/res_pjsip_pubsub.c \
  --replace-fail 'sscanf(line, "message-account: %s"' \
                 'sscanf(line, "message-account: %511s"'
```

### Metadata

- Package: asterisk 22.8.2
- Channel: nixpkgs unstable (rev 241313f), also reproduces on the pinned tree in use

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544954
