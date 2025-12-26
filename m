From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_background: init at 1.5
Date: Fri, 26 Dec 2025 17:42:54 +0000
Message-ID: <473630.c3693158295@nixpkgs.nixlore.dev>
In-Reply-To: <473630@nixpkgs.nixlore.dev>
References: <473630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473630#issuecomment-3693158295
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build was still failing, this time missing gssapi. Because pg_background references libpq, it basically needs all the postgres dependencies - thus I changed it to use `buildInputs = postgresql.buildInputs`. It now builds for me.
