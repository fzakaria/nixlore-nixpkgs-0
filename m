From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Thu, 02 Jul 2026 19:43:45 +0000
Message-ID: <532071.c4869859200@nixpkgs.nixlore.dev>
In-Reply-To: <532071@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#issuecomment-4869859200
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PatrickDaG I saw another pattern that I thought was better for here. Now you can set external path(s) in the `cfg.secrets` block and we will `LoadCredential` them and then export the value. This is cleaner, I think, and more obvious than the `_FILE` method. What do you think?

Currently I have no checks on setting the pepper, if you don't set it we'll generate one, if you do we won't. If your path is == the default (`/var/lib/homebox/api-pepper-secret`) the `homebox-setup` script should noop as the file will already exist.
