From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 11:25:26 +0000
Message-ID: <459416.rc2559631023@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.d2f2407e650c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2559631023
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
> @@ -0,0 +1,93 @@
> [...]
> +
> +  # NOTE: Always pre-increment since (( 0 )) sets an exit code of 1.
> +  for runpathEntry in "${origRunpathEntries[@]}"; do
> +    case $runpathEntry in
> +    # NOTE: This assumes all CUDA redistributables with stubs use cudaNamePrefix in name;
> +    # that should be safe given the redistributables are built with buildRedist, which does
> +    # this automatically.
> +    # Match on (sub)directories named stubs or lib inside a stubs output.

Suggestion: https://github.com/ConnorBaker/nixpkgs/compare/master...SomeoneSerge:nixpkgs:feat/cuda-stub-setup-hook?expand=1#diff-eae9bcc72a34e36c3c60a87b8ae816ceb6879f18b7d102c880b9bd6c5181c905R67 (drops the word "redistributable", drops extra prose)
