From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 20:26:11 +0000
Message-ID: <586729.rc4686073205@nixpkgs.nixlore.dev>
In-Reply-To: <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev> <586729.patch.855d12968c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#discussion_r4686073205
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -1756,6 +1790,145 @@ dry-activate: show what would be done if this configuration were activated
> [...]
> +    units: Vec<&str>,
> +    submitted_jobs: Rc<RefCell<HashMap<dbus::Path<'static>, Job>>>,
> +    exit_code: &mut Option<&mut i32>,
> +    scope: UnitScope,
> +) -> Result<(), dbus::Error> {
> +    if units.is_empty() {
> +        return Ok(());
> +    }

I think this should happen after the filter below.
