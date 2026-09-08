From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: The paperless-exporter.service fails creating a zip file
Date: Tue, 08 Sep 2026 18:19:01 +0000
Message-ID: <561312.c5589805823@nixpkgs.nixlore.dev>
In-Reply-To: <561312@nixpkgs.nixlore.dev>
References: <561312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561312#issuecomment-5589805823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default is re-set here https://github.com/NixOS/nixpkgs/blob/0dad558e5100c527d06f58017a6bc6986cd7cdcf/nixos/modules/services/misc/paperless.nix#L720 which should probably be a mkDefault instead, but as the error message has written, you must turn off https://github.com/NixOS/nixpkgs/blob/0dad558e5100c527d06f58017a6bc6986cd7cdcf/nixos/modules/services/misc/paperless.nix#L401 to allow using zip.

We are not going to introduce an assertion for that as those options might frequently change upstream and I do not want to replicate their effort.
