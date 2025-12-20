From: "jbott" <jbott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: fix loading buildx plugin
Date: Sat, 20 Dec 2025 04:25:42 +0000
Message-ID: <468812.c3677363654@nixpkgs.nixlore.dev>
In-Reply-To: <468812@nixpkgs.nixlore.dev>
References: <468812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468812#issuecomment-3677363654
X-GitHub-Login: jbott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaks docker_25, patch doesn't apply https://github.com/docker/cli/blob/25.0/cli-plugins/manager/manager_unix.go

Ah good catch, I didn't think to test that. Opened another PR that adds a version-specific patch for that version, and checked that all of the docker versions build (and `docker compose build` works successfully using buildx for each).

[docker_25: add version-specific system plugin dir patch for CLI v25](https://github.com/NixOS/nixpkgs/pull/472607)
