From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart_1_0: 1.0.0 -> 1.1.1; stalwart_1_0.webui: 2.0.0 -> 2.0.5; stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4; stalwart_1_0: rename to `stalwart_1`; stalwart_1_0.webui: rename to `stalwart_1.webui`; stalwart_1_0.spam-filter: rename to `stalwart_1.spam-filter`
Date: Mon, 09 Nov 2026 01:55:33 +0000
Message-ID: <582349.c6730388872@nixpkgs.nixlore.dev>
In-Reply-To: <582349@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349#issuecomment-6730388872
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I thought about this again, this should apply without causing conflicts with that one:

```diff
--- /dev/null
+++ b/pkgs/by-name/ro/rocksdb_11_8/package.nix
@@ -0,0 +1,12 @@
+{ rocksdb, fetchFromGitHub }:
+
+rocksdb.overrideAttrs rec {
+  pname = "rocksdb";
+  version = "11.8.1";
+  src = fetchFromGitHub {
+    owner = "meta";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-zjOo0H8/qA879Lcw5wHp2BZzOhl+/wYluxKD9RCfQ+0=";
+  };
+}
```

We can carry it here.
