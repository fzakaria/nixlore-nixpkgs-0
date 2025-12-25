From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Thu, 25 Dec 2025 23:11:51 +0000
Message-ID: <459543.c3691808320@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3691808320
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that per-output metadata does make sense. However, the problem we'd run into is figuring out how it is consumed. This is so it can properly be included in the SBOM's component type as well. We simply could just do 1:1 mapping but that might make us loose out on extra metadata. Obviously, we could check what inputs were included either by building and computing the reference or just checking which specific outputs were included. However, neither seems the most reliable way to me.

Now asking about SBOM components versus derivations is good because both are quite opaquely defined. I think SBOM components are defined based on the SBOM format, which there are several. I'm mostly familiar with CycloneDX but SPDX is also a very popular format. CycloneDX basically treats a component as a singular package. I don't think anything would stop us though from forcing CycloneDX SBOMs to be mapped to every single derivation. Though, there's some properties which are nix specific for CycloneDX that do map some things for the derivations & outputs. I don't think there's quite enough, especially with trying to deduplicating derivations which are the same package & version but a different configuration (ie systemd with TPM support enabled vs disabled).
