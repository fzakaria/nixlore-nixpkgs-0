From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv: unable to specify android sdk 36, always get 36.1
Date: Sat, 20 Dec 2025 00:56:35 +0000
Message-ID: <472561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472561
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I'm attempting to build a project in tauri.  It fails like so:

```
> Failed to find target with hash string 'android-36' in: /nix/store/p6q63798rvb97llm69cd259a9idnc9v1-androidsdk/libexec/android-sdk
```

And 

```
$ ls /nix/store/p6q63798rvb97llm69cd259a9idnc9v1-androidsdk/libexec/android-sdk/platforms/
android-36.1
```

Near as I can tell, it looks like the platform versions are going through a function `coerceIntVersion`  in `compose-android-packages.nix`.  But since I don't get android-36, I assume its bumping up to the latest 36, which is android-36.1.  

There doesn't seem to be a way to specify plain android-36 rather than android-36.1.  

I'm trying to figure out how to point tauri at 36.1, but no success so far.  Would be nice if 36 was possible in androidenv.

### Steps to reproduce

1) call composeAndroidPackages like so:

```
        androidComposition = androidEnv.composeAndroidPackages {
          includeNDK = true;
          platformToolsVersion = "36.0.1";
          buildToolsVersions = [ "36.0.0" "35.0.0" "34.0.0" ];
          platformVersions = [ "36" ];
          # maxPlatformVersion = "36";
          # platformVersions = [];
          # platformToolsVersion = "36.0.2";
          # buildToolsVersions = [ "36.1.0" "35.0.0" ];
          # platformVersions = [ "36" ];
          extraLicenses = [
            "android-googletv-license"
            "android-sdk-arm-dbt-license"
            "android-sdk-license"
            "android-sdk-preview-license"
            "google-gdk-license"
            "intel-android-extra-license"
            "intel-android-sysimage-license"
            "mips-android-sysimage-license"
          ];
        };
```

2) find that /libexec/android-sdk/platforms/ contains android-36.1 and not android-36

### Expected behaviour

would like to get /libexec/android-sdk/platforms/android-36

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251202.1aab892`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/nkr0b18rq2fm67mxv5w26sf03p2bbxqb-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472561
