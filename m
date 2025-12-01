From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openobserve
Date: Mon, 01 Dec 2025 09:47:52 +0000
Message-ID: <466672.c3595570225@nixpkgs.nixlore.dev>
In-Reply-To: <466672@nixpkgs.nixlore.dev>
References: <466672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466672#issuecomment-3595570225
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that build works with `RUSTFLAGS="-C target-feature=+aes,+sse2"`.

```diff
diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 41eb24d797..0da357e2fb 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -89,6 +89,8 @@
     GIT_VERSION = src.tag;
     GIT_COMMIT_HASH = "builtByNix";
     GIT_BUILD_DATE = "1970-01-01T00:00:00Z";
+
+    RUSTFLAGS = "-C target-feature=+aes,+sse2";
   };

   # requires network access or filesystem mutations
```

There are a number of compiler warnings, trivial issues that probably are not important.

Will look at creating a PR, first I want to verify it works; when I get time.

Also this appears to work as a work around in my nixos:

```nix
  openobserve = pkgs.openobserve.overrideAttrs (old: {
    env = (old.env or { }) // {
      RUSTFLAGS = (old.env.RUSTFLAGS or "") + " -C target-feature=+aes,+sse2";
    };
```
