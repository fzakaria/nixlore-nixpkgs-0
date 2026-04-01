From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owntracks-frontend: init at 2.15.3
Date: Wed, 01 Apr 2026 20:47:51 +0000
Message-ID: <503243.c4172876009@nixpkgs.nixlore.dev>
In-Reply-To: <503243@nixpkgs.nixlore.dev>
References: <503243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503243#issuecomment-4172876009
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the `owntracks-frontend` web app reads data from `owntracks-recorder`, but it's not assumed they run on the same machine (the recorder API URL is among the things configured in `config.js`). The `recorder` and `frontend` projects are quite independent (and in fact the `recorder` serves its own built-in web frontend) so I really don't think a shared module makes sense.

Instead, I would rather remove the comment and references to configuration and just have this package be "here's the bundle with the HTML/CSS/JS files for the frontend, serve them as you wish".
