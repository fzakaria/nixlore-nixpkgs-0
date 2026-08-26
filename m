From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Wed, 26 Aug 2026 16:52:18 +0000
Message-ID: <549345.rc3864882998@nixpkgs.nixlore.dev>
In-Reply-To: <549345.rc3791981672@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.rc3791981672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3864882998
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
> @@ -0,0 +1,345 @@
> [...]
> +        --replace-fail $'    case "compute":\n      return <MeshComputeSettingsCard />;' ""
> +      substituteInPlace desktop/src/features/agents/ui/agentConfigOptions.tsx \
> +        --replace-fail '  { id: "relay-mesh", label: "Buzz shared compute" },' ""
> +      substituteInPlace desktop/src/features/settings/ui/SettingsView.tsx \
> +        --replace-fail '    sections: ["agents", "compute", "experimental", "mobile", "updates"],' \
> +          '    sections: ["agents", "experimental", "mobile", "updates"],'
> +
> +      # Match the bundle metadata to Nixpkgs' toolchain compatibility floor.

Yes. Without an explicit value, the aarch64 Tauri build targets macOS 11.0 while the current Nixpkgs Rust standard library targets macOS 14.0. The package now uses `stdenv.hostPlatform.darwinMinVersion` and checks both the Mach-O `LC_BUILD_VERSION` and `Info.plist`; the final artifact reports 14.0 in both places.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting this reply. I reviewed it and accept responsibility for its contents.
