From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdenlive: fix GTK3 GSettings schema lookup
Date: Sun, 13 Sep 2026 20:22:43 +0000
Message-ID: <562963.c5655877573@nixpkgs.nixlore.dev>
In-Reply-To: <562963@nixpkgs.nixlore.dev>
References: <562963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562963#issuecomment-5655877573
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I investigate how the Qt platform plugin is built/wrapped and how it should expose GTK3's schema directory at runtime?

Just add `pkgs.glib.getSchemaDataDirPath pkgs.gtk3` to `XDG_DATA_DIRS` in `wrapQtAppsHook`?
