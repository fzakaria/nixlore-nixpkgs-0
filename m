From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Sun, 04 Jan 2026 09:35:21 +0000
Message-ID: <471712.rc2659535738@nixpkgs.nixlore.dev>
In-Reply-To: <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2659535738
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    site_packages=$out/${python3Packages.python.sitePackages}
> +    cp -r $src/librelane/scripts $site_packages/librelane/
> +    cp -r $src/librelane/examples $site_packages/librelane/
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/librelane \
> +      --set PYTHONPATH "$PYTHONPATH" \

Oh, this would fix the yosys/openroad interpreter issue. The difference being trying to use `python3 -m librelane --smoke-test` would still fail, as would attempting to use librelane as a library:

```
from librelane.flows import Flow

Classic = Flow.factory.get("Classic")

flow = Classic(
    {
        "PDK": "sky130A",
        "DESIGN_NAME": "spm",
        "VERILOG_FILES": ["./src/spm.v"],
        "CLOCK_PORT": "clk",
        "CLOCK_PERIOD": 10,
    },
    design_dir=".",
)

flow.start()
```

But this works considering LibreLane isn't in the Python module packageset.

---

The way I handle it upstream is by essentially replicating "withPackages" for the Yosys and OpenROAD binaries to ensure they get their own site-packages with version-appropriate click and pyyaml.

For Yosys, this could be very easily handled by switching to Pyosys if https://github.com/NixOS/nixpkgs/issues/23676 weren't somehow still a thing.
