From: "emily-lavender" <emily@foggy.city>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] doc: add release notes for fennel change
Date: Fri, 09 Oct 2026 07:37:23 +0000
Message-ID: <572037.patch.07099d1fecb3@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037/commits/07099d1fecb35ce2b6724e12eb2187e0fa4f616c
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 89fb65d784d4..5ee45d21bf76 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -215,6 +215,8 @@
 
 - `luaPackages.lrexlib-pcre` has been removed as part of the process to fully migrate from the end-of-life PRCE library to PCRE2. `luaPackages.lrexlib-pcre2` and multiple other versions of lrexlib can be used instead.
 
+- `luaPackages.fennel` has been moved to `fennel`. Specifying the lua version of the fennel compiler should not be necessary, as generated code works across lua versions. In the rare case that version-specific features are needed at compile time, this can still be done by passing a `luaVersion` argument (ex. `fennel.override { luaVersion = luajit; }`) or by directly running `${fennel}/share/lua/5.5/fennel.lua` with another lua runtime.
+
 - `hostapd` was upgraded to version 2.12+, which moves move supported, basic, and beacon transmission rate configuration to be at BSS level instead of per-radio for all BSSs. Refer to the [upstream example config](https://git.w1.fi/cgit/hostap/plain/hostapd/hostapd.conf) for details.
 
 - `pnpm_10` was upgraded to version 10.34.1+, which introduced stricter integrity checks. If you encounter `ERR_PNPM_MISSING_TARBALL_INTEGRITY`, you can fall back to the older `pnpm_10_34_0`.
