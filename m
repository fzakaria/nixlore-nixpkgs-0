From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: the app is not starting
Date: Tue, 10 Feb 2026 09:24:08 +0000
Message-ID: <461072.c3876395211@nixpkgs.nixlore.dev>
In-Reply-To: <461072@nixpkgs.nixlore.dev>
References: <461072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461072#issuecomment-3876395211
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cannot mix incompatible Qt library (6.9.2) with this library (6.9.3)

This is the core issue. You have to use the same Qt (preferably from the same nixpkgs checkout) for home-manager and prismlauncher. If you don't, you have to unset at least `QT_QPA_PLATFORMTHEME`, `QT_STYLE_OVERRIDE` and `QT_PLUGIN_PATH` to prevent loading any plugins from different Qt versions. Same as https://github.com/NixOS/nixpkgs/issues/227795
