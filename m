From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc: document fixing incomplete Mattermost plugin lockfiles
Date: Fri, 04 Dec 2026 14:33:42 +0000
Message-ID: <597520.patch.19806c1dae39@nixpkgs.nixlore.dev>
In-Reply-To: <597520@nixpkgs.nixlore.dev>
References: <597520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597520/commits/19806c1dae39bddb98afd232e75294ba7fd245d2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration/mattermost.chapter.md       | 24 +++++++++++++++++++
 nixos/doc/manual/redirects.json               |  3 +++
 2 files changed, 27 insertions(+)

diff --git a/nixos/doc/manual/configuration/mattermost.chapter.md b/nixos/doc/manual/configuration/mattermost.chapter.md
index 4d3d9b2057c7..3c7ed54d44e1 100644
--- a/nixos/doc/manual/configuration/mattermost.chapter.md
+++ b/nixos/doc/manual/configuration/mattermost.chapter.md
@@ -130,3 +130,27 @@ and runtime dependencies for a sandbox build.
 See `pkgs/by-name/ma/mattermost/build-plugin.nix` for all the options.
 As in the previous example, once the plugin is installed and the config rebuilt,
 you can enable this plugin in the System Console.
+
+### Fix an incomplete plugin lockfile {#sec-mattermost-plugins-lockfile}
+
+Some plugins ship a `webapp/package-lock.json` with entries that lack a `resolved` URL or an `integrity` hash.
+Nix cannot fetch these dependencies, so the plugin fails to build.
+Add the missing fields by running `npm-lockfile-fix` in the `postFetch` of the `src` fetcher:
+
+```nix
+fetchFromGitHub {
+  owner = "mattermost";
+  repo = "mattermost-plugin-playbooks";
+  rev = "b06e204b804fef1d740be2e314cb94516fad1752";
+  hash = "sha256-TLnDbEcP3yvd0rCnLxz+Bi6gjia891s0IT5Zchb5kvo=";
+  postFetch = ''
+    ${lib.getExe npm-lockfile-fix} $out/webapp/package-lock.json
+  '';
+}
+```
+
+`npm-lockfile-fix` downloads the missing fields from the npm registry.
+The build sandbox has no network access, so the tool fails in `postPatch`.
+
+`npm-lockfile-fix` skips entries whose version it cannot find on the npm registry.
+Fix those entries with your own commands earlier in the same `postFetch`.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 18e838bc3b12..0d3767a0d5c3 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -535,6 +535,9 @@
   "sec-mattermost-plugins-build": [
     "index.html#sec-mattermost-plugins-build"
   ],
+  "sec-mattermost-plugins-lockfile": [
+    "index.html#sec-mattermost-plugins-lockfile"
+  ],
   "sec-nixos-test-wifi": [
     "index.html#sec-nixos-test-wifi"
   ],
