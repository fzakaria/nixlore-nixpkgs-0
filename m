From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Several uses of `build-support/setup-hooks/role.bash` not properly substituted.
Date: Sun, 12 Apr 2026 03:57:35 +0000
Message-ID: <509166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509166
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such as:

https://github.com/NixOS/nixpkgs/blob/6c2e599e636dd65c4c2f0a018ef88e222ace690f/pkgs/build-support/cc-wrapper/default.nix#L594-L596

https://github.com/NixOS/nixpkgs/blob/6c2e599e636dd65c4c2f0a018ef88e222ace690f/pkgs/build-support/bintools-wrapper/default.nix#L279-L282

Which results in code like:

```bash
getTargetRoleWrapper ()
{

    case $targetOffset in
        -1)
            export NIX_@wrapperName@_TARGET_BUILD_@suffixSalt@=1
        ;;
        0)
            export NIX_@wrapperName@_TARGET_HOST_@suffixSalt@=1
        ;;
        1)
            export NIX_@wrapperName@_TARGET_TARGET_@suffixSalt@=1
        ;;
        *)
            echo "gettext-0.26: used as improper sort of dependency" 1>&2;
            return 1
        ;;
    esac
}
```

being sourced into the environment. But `NIX_@wrapperName@_TARGET_HOST_@suffixSalt@` is not a valid bash variable name.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509166
