From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] doc: note stellar-core 30.0.0 backport on 26.05
Date: Wed, 11 Nov 2026 09:14:48 +0000
Message-ID: <586630.patch.8d9cc3f52bbc@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/8d9cc3f52bbcb649173e1b83ac69af3f857ce495
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the protocol and peer compatibility changes for the backport of #575115. Version 30.0.0 no longer accepts connections from nodes older than 29.0.0, so stable users need the update to remain compatible with newer peers.

Assisted-by: Codex (GPT-6 Astra)
---
 doc/release-notes/rl-2605.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index f32ffdad3585..bb3f03a48dfd 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -137,6 +137,11 @@
 
 - `sing-box` has been updated to 1.13.0, which has removed some deprecated options.  See [upstream documentation](https://sing-box.sagernet.org/configuration/) for details and migration options.
 
+- `stellar-core` has been updated from 27.0.0 to 30.0.0 to support Stellar protocol 30 and maintain compatibility with newer network peers.
+  Nodes running 30.0.0 can no longer connect to nodes older than 29.0.0.
+  Account banning no longer has any effect: this includes `banaccounts`, `unbanaccounts`, `FILTERED_G_ADDRESSES`, and `tx?force=true`.
+  See the upstream release notes for [28.0.0](https://github.com/stellar/stellar-core/releases/tag/v28.0.0), [29.0.0](https://github.com/stellar/stellar-core/releases/tag/v29.0.0), and [30.0.0](https://github.com/stellar/stellar-core/releases/tag/v30.0.0) for the protocol changes.
+
 - `cargo-codspeed` has been updated from `3.0.5` to `4.2.0`. Version `4.0.0` includes breaking changes. For more information read the [changelog for 4.0.0](https://github.com/CodSpeedHQ/codspeed-rust/releases/tag/v4.0.0).
 
 - `commafeed` has been updated to version 7.0.0, which includes changes impacting its security. Please see [upstream's release notes](https://github.com/Athou/commafeed/releases/tag/7.0.0) for details.
