From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: Fix wrapper for Gnome environments
Date: Fri, 08 May 2026 03:29:55 +0000
Message-ID: <516030.c4403070248@nixpkgs.nixlore.dev>
In-Reply-To: <516030@nixpkgs.nixlore.dev>
References: <516030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516030#issuecomment-4403070248
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not believe this is the correct way to fix this; instead, the system's `XDG_DATA_DIRS` environment variable should be modified to make GTK's `gsettings-schemas` visible.  

Qt Creator is a Qt application and makes absolutely no use of GTK. This issue is likely caused by the use of a Qt plugin—such as QGnomePlatform—and should be resolved by modifying system-level environment variables rather than by configuring `wrapGAppsHook3` for a single application.
