From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golazo: derivation improvements
Date: Sun, 14 Jun 2026 22:30:18 +0000
Message-ID: <530925.rc3410360866@nixpkgs.nixlore.dev>
In-Reply-To: <530925.patch.60c95a783773@nixpkgs.nixlore.dev>
References: <530925@nixpkgs.nixlore.dev> <530925.patch.60c95a783773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530925#discussion_r3410360866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golazo/0001-disable-update-flag.patch b/pkgs/by-name/go/golazo/0001-disable-update-flag.patch
> @@ -0,0 +1,11 @@
> [...]
> +index 7b42feb..4611792 100644
> +--- i/cmd/root.go
> ++++ w/cmd/root.go
> +@@ -226,6 +226,5 @@ func Execute() {
> + func init() {
> + 	rootCmd.Flags().BoolVar(&mockFlag, "mock", false, "Use mock data for all views instead of real API data")
> + 	rootCmd.Flags().BoolVar(&debugFlag, "debug", false, "Enable debug logging to "+data.DebugLogPath())
> +-	rootCmd.Flags().BoolVarP(&updateFlag, "update", "u", false, "Update golazo to the latest version")

Can't we early return in the update function with an error that this is not supported on nixpkgs?
