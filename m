From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Thu, 16 Oct 2025 14:57:30 +0000
Message-ID: <449760.rc2436358387@nixpkgs.nixlore.dev>
In-Reply-To: <449760.rc2436313682@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev> <449760.rc2436313682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2436358387
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/linux.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/linux.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ln -s "$out/usr/lib" "$out/lib"
> +
> +    gappsWrapperArgs+=(--argv0 "$out/bin/.thunderbird-wrapped")
> +
> +    # See: https://github.com/mozilla/policy-templates/blob/master/README.md
> +    mkdir -p "$out/lib/thunderbird-bin-${version}/distribution";
> +    ln -s ${policiesJson} "$out/lib/thunderbird-bin-${version}/distribution/policies.json";
> +  '';

Didn't know hooks didn't ran when overriding the phase like this.
