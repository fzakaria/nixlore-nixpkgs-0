From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] glib: 2.88.3 -> 2.88.4
Date: Thu, 05 Nov 2026 23:36:17 +0000
Message-ID: <575749.c6672373051@nixpkgs.nixlore.dev>
In-Reply-To: <575749@nixpkgs.nixlore.dev>
References: <575749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575749#issuecomment-6672373051
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure bisected to https://gitlab.gnome.org/GNOME/glib/-/commit/7e41a57659b0ed2b9afad8d476c59216ff7c04f3

There's a buffer overflow happening here due to the increased size of `path`: https://gitlab.gnome.org/GNOME/glib/-/blob/7e41a57659b0ed2b9afad8d476c59216ff7c04f3/gio/gunixsocketaddress.c#L283
