From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Sat, 07 Mar 2026 00:28:12 +0000
Message-ID: <497015.r3906738265@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#pullrequestreview-3906738265
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These should most likely be tmpfile rules

systemd.tmpfiles.rules = [
  # 'd' creates the directory if it doesn't exist (like mkdir -p)
  # syntax: Type Path Mode User Group Age Argument
  "d '${cfg.stateDir}/ui' 0700 user group - -"
  
  # 'Z' recursively sets ownership and access mode (like chmod -R)
  "Z '${cfg.stateDir}/ui' 0700 user group - -"
];
