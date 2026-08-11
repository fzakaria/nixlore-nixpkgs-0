From: "mcnesium" <mcnesium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fosrl-pangolin: No write permissions in the `.next` dir
Date: Tue, 11 Aug 2026 08:53:33 +0000
Message-ID: <538346.c5251037476@nixpkgs.nixlore.dev>
In-Reply-To: <538346@nixpkgs.nixlore.dev>
References: <538346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538346#issuecomment-5251037476
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually did a `sudo chmod -R u=rwX,go=rX /var/lib/pangolin/.next`, but after the `sudo systemctl restart pangolin` this and the existing subdirectories `server` and `static` were reset to `dr-xr-xr-x` and the journal stated 

> Error: EACCES: permission denied, mkdir '/var/lib/pangolin/.next/cache'

Seems to work when doing the `chmod` but then *not* restarting the service. However, this will still break next time the service restarts for whatever reason.
