From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golazo: derivation improvements
Date: Tue, 16 Jun 2026 02:41:56 +0000
Message-ID: <530925.rc3417802986@nixpkgs.nixlore.dev>
In-Reply-To: <530925.rc3410360866@nixpkgs.nixlore.dev>
References: <530925@nixpkgs.nixlore.dev> <530925.rc3410360866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530925#discussion_r3417802986
X-GitHub-Login: rafaelrc7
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

@SuperSandro2000 I've done it. I patched the function used to check if the update should be run. Now, in the paths it would do so, it returns an error message saying that it's unsupported for the nixpkgs package.
