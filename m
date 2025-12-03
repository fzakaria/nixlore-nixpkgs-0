From: "aguirre-matteo" <aguirre-matteo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins.epubmerge: init at 3.2.0
Date: Wed, 03 Dec 2025 12:38:57 +0000
Message-ID: <435104.c3606667497@nixpkgs.nixlore.dev>
In-Reply-To: <435104@nixpkgs.nixlore.dev>
References: <435104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435104#issuecomment-3606667497
X-GitHub-Login: aguirre-matteo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply. Yeah, @ambroisie is right, it would be easier if we name the zip file as `${pname}.zip`. Still, I'm not quite sure if we could use `symlinkJoin` in this case, because plugins store their logs and settings in `/plugins`, so if we do `xdg.configFile."calibre/plugins".source = lib.symlinkJoin { paths = cfg.plugins; };` then users won't be able to set the plugins settings in the GUI plus the risk of Calibre crashing since the `/nix` filesystem is read-only.
