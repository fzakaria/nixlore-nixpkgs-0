From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: healthchecks 4.4: django rejects `EMAIL_HOST_PASSWORD`
Date: Thu, 29 Oct 2026 16:31:07 +0000
Message-ID: <571104.c6502441675@nixpkgs.nixlore.dev>
In-Reply-To: <571104@nixpkgs.nixlore.dev>
References: <571104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571104#issuecomment-6502441675
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to work on this. Reasonable adept at python but not a django person -- removing the `local_settings.py` stuff from the package results in a failing module at `collectstatic` that I think is due to missing `STATIC_ROOT`; restoring just that setting in `settings.py` and it works, even though `STATIC_ROOT` is properly set in the environmentFile. So it appears that the django `manage.py` stuff relies on `(local_)settings.py` irrespective of env vars.

It looks like everything else is a secret, so I think I can restore just that one setting, and it should work?
