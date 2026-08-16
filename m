From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Sun, 16 Aug 2026 14:33:08 +0000
Message-ID: <549345.rc3791980938@nixpkgs.nixlore.dev>
In-Reply-To: <549345.patch.1b200f579bc1@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.patch.1b200f579bc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3791980938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
> @@ -0,0 +1,345 @@
> [...]
> +        --replace-fail 'import { MeshComputeSettingsCard } from "@/features/mesh-compute/ui/MeshComputeSettingsCard";' "" \
> +        --replace-fail $'  {\n    value: "compute",\n    label: "Compute",\n    icon: Cpu,\n  },' "" \
> +        --replace-fail $'    case "compute":\n      return <MeshComputeSettingsCard />;' ""
> +      substituteInPlace desktop/src/features/agents/ui/agentConfigOptions.tsx \
> +        --replace-fail '  { id: "relay-mesh", label: "Buzz shared compute" },' ""
> +      substituteInPlace desktop/src/features/settings/ui/SettingsView.tsx \
> +        --replace-fail '    sections: ["agents", "compute", "experimental", "mobile", "updates"],' \
> +          '    sections: ["agents", "experimental", "mobile", "updates"],'

Please do this as a patch, this is getting to complicated to maintain
