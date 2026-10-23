From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: 1.0.0-beta.18 -> 1.0.0-beta.21
Date: Fri, 23 Oct 2026 19:41:40 +0000
Message-ID: <577955.rc4363563115@nixpkgs.nixlore.dev>
In-Reply-To: <577955.patch.1b573fb4fa10@nixpkgs.nixlore.dev>
References: <577955@nixpkgs.nixlore.dev> <577955.patch.1b573fb4fa10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577955#discussion_r4363563115
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cf/tests.nix b/pkgs/by-name/cf/cf/tests.nix
> @@ -9,6 +10,7 @@
>  runCommand "cf-functional-tests"
>    {

`passthru.tests.functional` then still fails on darwin for two sandbox reasons: workerd can't listen on 127.0.0.1 (`__darwinAllowLocalNetworking = true`) and miniflare's FSEvents watcher is denied, which libuv reports as `EMFILE (sandboxProfile = ''(allow mach-lookup (global-name "com.apple.FSEvents"))''`, as nodejs and watchfiles do). With all three changes the package and its tests pass for me on aarch64-darwin

```suggestion
  {
    __darwinAllowLocalNetworking = true;
    sandboxProfile = ''
      (allow mach-lookup (global-name "com.apple.FSEvents"))
    '';
```
