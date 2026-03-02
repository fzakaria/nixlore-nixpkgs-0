From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchgit.withGitConfig: fix evaluation in cross
Date: Mon, 02 Mar 2026 01:42:08 +0000
Message-ID: <494233.c3981564863@nixpkgs.nixlore.dev>
In-Reply-To: <494233@nixpkgs.nixlore.dev>
References: <494233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494233#issuecomment-3981564863
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
   withGitConfig =
     let
       pkgs = import ../../.. {
         system = stdenv.hostPlatform.system;
-        config = config // {
+        config = (lib.removeAttrs config [ "gitConfigFile" ] ) // {
           gitConfig = {
             url."https://github.com".insteadOf = "https://doesntexist.forsure";
           };
         };
       };
     in
     pkgs.testers.invalidateFetcherByDrvHash pkgs.fetchgit {
```

well in any case: `config.gitConfigFile = null;` (the default) overrides `gitConfig = { ... }`. let me check how cross behaves if i apply that.
