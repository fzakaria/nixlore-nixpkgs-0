From: "helgeu" <helgeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: October 2026 SDK channel updates (8.0, 9.0, 10.0, 11.0)
Date: Mon, 26 Oct 2026 08:12:52 +0000
Message-ID: <574338.c6411300455@nixpkgs.nixlore.dev>
In-Reply-To: <574338@nixpkgs.nixlore.dev>
References: <574338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574338#issuecomment-6411300455
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested your fixup on `aarch64-darwin` at 659c157:

- `dotnet_10_0_4xx.vmr` unchanged: fails with NU1102 for `Microsoft.NETCore.App.Ref` / `Microsoft.AspNetCore.App.Ref` 8.0.32 (same as your Linux result).
- With your `ArcadeAzureIntegration.csproj` fixup (applied in `postPatch`): builds. The resulting SDK reports `10.0.402`.

For context: 8.0.32 is not pinned anywhere. `src/sdk/eng/Versions.props` computes `VersionFeature80 = VersionSDKMinorPatch + 30`, and arcade targets `$(NetMinimum)` (net8.0). The 1xx bootstrap feed only has 8.0.0, so dropping net8 from that project is the right fix. As a sanity check, adding the 8.0.32 ref packs from nuget.org to the bootstrap artifacts also builds, but that adds prebuilts, so your approach is better.

_AI disclosure: I used OpenCode (claude-opus-5.5) to run these builds and draft this comment. I reviewed the results before posting._
