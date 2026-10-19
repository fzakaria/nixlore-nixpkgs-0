From: "jgopel" <jgopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: generate source metadata from the Grafana API
Date: Mon, 19 Oct 2026 13:30:07 +0000
Message-ID: <575835.rc4314395019@nixpkgs.nixlore.dev>
In-Reply-To: <575835.rc4310527550@nixpkgs.nixlore.dev>
References: <575835@nixpkgs.nixlore.dev> <575835.rc4310527550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575835#discussion_r4314395019
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
> @@ -1,45 +1,63 @@
> [...]
> +      ][]
> +    | .[0] as $package
> +    | select($packages | has($package))
> +    | @tsv
> +  ' <<<"$packages")" || return
> +  readonly platforms
> +
> +  if [[ -n "$platforms" ]]; then

Great question - I considered the same thing in development here and ultimately went with this approach because the `any` target bundles together all of platform specific binaries, making it ~6x larger in my investigation. This did not seem worth it to me for the flexibility it offers.

Additionally, Grafana only supports x86 linux, arm64 linux, riscv64 linux, and arm64 darwin. Proof: https://github.com/NixOS/nixpkgs/blob/8e29a3486d156a5c8ccbce958310105bb4dc0e54/pkgs/by-name/gr/grafana/package.nix#L171-176. None of the Grafana plugins support RISCV at all, so x86 linux, arm64 linux, and arm64 darwin is a complete set here without upstream changes.

One thing we could do here is to include `any` in all cases and use it as a (less than optimal) fallback for platforms that don't have explicit support here. This would allow, eg, someone to add a new supported platform to the Grafana server and for the plugins to immediately work there, but with a potential blind spot to an introduced inefficiency. I've roughed those changes out locally and they appear reasonable, but I haven't gone all the way down the rabbit hole with them.
