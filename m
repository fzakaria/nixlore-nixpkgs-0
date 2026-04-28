From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: ProtectHome=yes prevents the config file from be installed in the home directory
Date: Tue, 28 Apr 2026 12:50:35 +0000
Message-ID: <514206.c4335392958@nixpkgs.nixlore.dev>
In-Reply-To: <514206@nixpkgs.nixlore.dev>
References: <514206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514206#issuecomment-4335392958
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we agree that removing `ProtectHome` from the module is not desired, as it'd lessen the hardening for all users, while only being necessary for those that want to use `/home`. Be it for the config and/or for saving the downloads.

If the user does want to use `/home` for any files they could override `ProtectHome` themselves.

Extending the option description is the simplest solution here. Than at least somewhere the `ProtectHome` behavior is described. A warning is more complex and could cover `configDir`. But this requires more code and still it'd be difficult to cover all paths, also those set interactively.

I'd also vote for extending the option description. Would you be willing to create a PR for this @bluemonk?
