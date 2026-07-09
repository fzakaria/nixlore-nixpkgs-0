From: "jsqu4re" <jsqu4re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wtp: init at 2.10.3
Date: Thu, 09 Jul 2026 14:29:00 +0000
Message-ID: <539946.rc3552397382@nixpkgs.nixlore.dev>
In-Reply-To: <539946.rc3552263162@nixpkgs.nixlore.dev>
References: <539946@nixpkgs.nixlore.dev> <539946.rc3552263162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539946#discussion_r3552397382
X-GitHub-Login: jsqu4re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtp/package.nix b/pkgs/by-name/wt/wtp/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-zsSNo1MQgpvH3ZSd3kmvdIpOCVJgSu1/pYLltx/9dZg=";
> +
> +  subPackages = [ "cmd/wtp" ];
> +  __structuredAttrs = true;
> +
> +  checkFlags = [ "-skip=TestAddCommand_Integration" ];

```
      > Running phase: checkPhase
       > --- FAIL: TestAddCommand_Integration (0.00s)
       >     --- FAIL: TestAddCommand_Integration/should_coordinate_all_components_successfully (0.00s)
       >         add_test.go:718:
       >                 Error Trace:    /build/source/cmd/wtp/add_test.go:718
       >                   Error:          "not in a git repository\n\nSolutions:\n  • Run 'git init' to create a new repository\n  • Navigate to an existing git repository\n  • Check if you're in the correct directory" does not contain "not found"
       >                   Test:           TestAddCommand_Integration/should_coordinate_all_components_successfully
       > FAIL
       > FAIL      github.com/satococoa/wtp/v2/cmd/wtp     0.011s
       > FAIL
```

There is an issue with the test in the sandbox it seems. I could try adding git as a `checkInput` ... let me see
