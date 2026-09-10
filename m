From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.chrony: new option `keyFile`
Date: Thu, 10 Sep 2026 19:46:23 +0000
Message-ID: <548902.c5624492563@nixpkgs.nixlore.dev>
In-Reply-To: <548902@nixpkgs.nixlore.dev>
References: <548902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548902#issuecomment-5624492563
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR updated with a release note.  I regret the churn involved.  No code changes since @vifino's approval.

It has occurred to me that it might be useful to make the systemd service have an `ExecStartPre` script that checks the key file and the daemon configuration, and generates system log warnings for these cases:

- There is a _non-empty_ key file in the old location and it isn't mentioned in the daemon configuration.  This is the non-backward-compatible case: someone manually added keys to the empty file created by the old module.
- There is an empty key file in the old location and it isn't mentioned in the daemon configuration; it can probably be deleted.
- There is a non-empty key file in the old location that _is_ mentioned in the daemon configuration; the admin has more work to do (the key file shouldn't be left in the old location
- There is an empty key file in any location, that _is_ mentioned in the configuration; this is equivalent to turning the option off, so either the option should be turned off or keys should be provided

I'm inclined to make that a separate PR, but I can add it to this one if you'd prefer.  Or not do it, if you think it unnecessary.
