From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] nixos/gotenberg: disable the OpenTelemetry exporters by default
Date: Wed, 04 Nov 2026 18:58:06 +0000
Message-ID: <578405.c6639349771@nixpkgs.nixlore.dev>
In-Reply-To: <578405@nixpkgs.nixlore.dev>
References: <578405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578405#issuecomment-6639349771
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible, but 8.34 → 8.38 changes behaviour on a stable branch: since 8.35 the outbound client no longer inherits `HTTP_PROXY`/`HTTPS_PROXY` (needs the new `--*-enable-environment-proxy` flags), and since 8.38 every Chromium conversion gets its own browser context, so cookies/storage no longer carry over unless `--chromium-shared-browser-context` is set. It also needs Go 1.27. That's why I went for the minimal module change here. If you'd rather have the update on 26.05 anyway, I'm happy to open the backport once #578403 is merged and close this one.

Correction to the description: master is still on 8.36.0, so it only stops needing this once #578403 lands.
