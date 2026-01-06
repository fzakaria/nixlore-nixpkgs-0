From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Tue, 06 Jan 2026 20:56:47 +0000
Message-ID: <472934.c3716317733@nixpkgs.nixlore.dev>
In-Reply-To: <472934@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#issuecomment-3716317733
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [newest qui release](https://github.com/autobrr/qui/releases) also has hardlink support. Will need to rework the service a bit to allow for hardlinking.

For hardlinking to work, the service needs `rw` permissions on the downloaded files. With `DynamicUser = true` this is difficult because of the implied `ProtectSystem=strict`. This makes the download folder readonly in most cases, I assume.

Will do the following:
- Remove `DynamicUser`
- Add option for user/group so the service can get the right permissions for the downloaded files
- Add hardening options to compensate for removing `DynamicUser`
