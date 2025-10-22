From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.18.2 -> 0.19.4
Date: Wed, 22 Oct 2025 00:35:18 +0000
Message-ID: <454144.rc2450046349@nixpkgs.nixlore.dev>
In-Reply-To: <454144.patch.40c8149187de@nixpkgs.nixlore.dev>
References: <454144@nixpkgs.nixlore.dev> <454144.patch.40c8149187de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454144#discussion_r2450046349
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -72,6 +69,16 @@ buildDotnetModule (finalAttrs: {
> [...]
> +    ${lib.optionalString finalAttrs.doCheck ''
> +      # For some reason these tests fail (intermittently?) with a zero timestamp
> +      touch tests/NexusMods.UI.Tests/WorkspaceSystem/*.verified.png
> +
> +      # Fix expected version number in text fixture
> +      # https://github.com/Nexus-Mods/NexusMods.App/issues/4030
> +      substituteInPlace tests/NexusMods.Backend.Tests/EventTrackerTests.Test_PrepareRequest.verified.txt \
> +        --replace-fail 0.0.1 ${finalAttrs.version}

Added this workaround for https://github.com/Nexus-Mods/NexusMods.App/issues/4030
