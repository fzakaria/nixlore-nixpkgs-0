From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Tue, 02 Dec 2025 21:05:09 +0000
Message-ID: <465963.c3603957620@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3603957620
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I am here, I managed to avoid linking the app directly to `/run/current-system/share/cockpit`. All of these (plugins included) are now in `/etc/cockpit/share/cockpit/`.
I based my modification on this doc: https://cockpit-project.org/guide/latest/packages

I would have preferred using the build option `--prefix` however this modifies a lot of the build process, and the build fails with this option. It would have needed too many modifications.

Tested, it is functionally working on my server.
