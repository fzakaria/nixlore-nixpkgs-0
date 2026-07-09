From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvox: init at 8.26.2
Date: Thu, 09 Jul 2026 08:33:01 +0000
Message-ID: <496295.rc3550119646@nixpkgs.nixlore.dev>
In-Reply-To: <496295.patch.5778a66cc796@nixpkgs.nixlore.dev>
References: <496295@nixpkgs.nixlore.dev> <496295.patch.5778a66cc796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496295#discussion_r3550119646
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvox/package.nix b/pkgs/by-name/op/openvox/package.nix
> @@ -2,30 +2,31 @@
> [...]
> +    homepage = "https://github.com/OpenVoxProject/openvox";
> +    changelog = "https://github.com/OpenVoxProject/openvox/blob/main/CHANGELOG.md";
>      license = lib.licenses.asl20;
>      mainProgram = "puppet";
> -    maintainers = with lib.maintainers; [ baloo ];
> +    maintainers = with lib.maintainers; [ skyethepinkcat ];
>    };
>  }

Would you like to wait two weeks for the staging change in PR #539303 to land on `master`, or would you prefer to merge `openvox` sooner?

1. If the former, here is a PR tracker:
   https://nixpk.gs/pr-tracker.html?pr=539303
2. If the latter, apply the following suggestion as a separate commit with proper commit message (Something like "openvox: ..." instead of "Apply review suggestion" or "Update file") and be reminded to revert it in a subsequent PR in the future.
   (The diff is only at the beginning and the end.)

```suggestion
((bundlerApp.override { ruby = ruby_3_4; }) {
  pname = "openvox";
  gemdir = ./.;
  exes = [ "puppet" ];

  passthru = {
    tests.version = testers.testVersion {
      package = openvox;
      command = "HOME=$(mktemp -d) puppet --version";
      inherit ((import ./gemset.nix).openvox) version;
    };
    updateScript = bundlerUpdateScript "openvox";
  };

  meta = {
    description = "Server automation framework and application";
    homepage = "https://github.com/OpenVoxProject/openvox";
    changelog = "https://github.com/OpenVoxProject/openvox/blob/main/CHANGELOG.md";
    license = lib.licenses.asl20;
    mainProgram = "puppet";
    maintainers = with lib.maintainers; [ skyethepinkcat ];
  };
  # Workaround `bundlerApp` not specifying `__structuredAttrs = true` for its result package.
  # TODO(@skyethepinkcat): Revert/remove after PR #539303 lands on the master branch.
}).overrideAttrs
  {
    __structuredAttrs = true;
  }
```
