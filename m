From: "psionic-k" <psionic-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratex: init at 0.1.16
Date: Fri, 20 Nov 2026 20:01:32 +0000
Message-ID: <582855.c7049341133@nixpkgs.nixlore.dev>
In-Reply-To: <582855@nixpkgs.nixlore.dev>
References: <582855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582855#issuecomment-7049341133
X-GitHub-Login: psionic-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream posted a tag that is new enough to include a `Cargo.lock`, which made this package more normal.  Here is the diff from prior version to current:

```
@@ -7,19 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ratex";
-  # Upstream has not yet shipped a tag since adding Cargo.lock to its src.
-  version = "0.1.15-unstable-2026-10-31";
+  version = "0.1.16";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "erweixin";
     repo = "RaTeX";
-    rev = "f0ef2cf7c15d85c41743d4bd2df19759cf0dfee3";
-    hash = "sha256-r23xqB+NKTY/RynJoGYA8Tyf5myhefujKZJovsBzSbk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iSN29xs40YwRKqIYzhW4VGHbp43Izri0L4qMxPjhtQk=";
   };
 
-  cargoHash = "sha256-Zdhk7Y7xLzmc0t0F5AUm5NbA4OUaAZBzaEwcGgSPgZA=";
+  cargoHash = "sha256-Od8mvBK7eeaar23xz5rdBkZEpYVNyJlLlAns1TuLhKM=";
```

Whenever upstream pushes tags, I get notifications from the upstream.  As I'm told, Nixpkgs will also ping me via some automation.
