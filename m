From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-vpn: Split tunneling backend missing from package.
Date: Wed, 30 Sep 2026 23:47:35 +0000
Message-ID: <559185.c5921770648@nixpkgs.nixlore.dev>
In-Reply-To: <559185@nixpkgs.nixlore.dev>
References: <559185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559185#issuecomment-5921770648
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is probably also related to the fact that `proton-vpn-api-core` is still at `v5.2.3`. Split tunneling was introduced in `v5.3.0`:

https://github.com/ProtonVPN/python-proton-vpn-api-core/blob/0dd3a605bf23a810ca2801b26f71e39f7d309168/versions.yml#L379-L384

Edit: The Proton GTK application doesn't include `proton-vpn-daemon` in it's dependcies. See https://github.com/ProtonVPN/proton-vpn-gtk-app/blob/8c61c680aba3f3f9a94aa23249de9366f9a5e638/setup.py#L45-L69. 

I suspect by updating the `proton-vpn` packages this issue gets resolved.
