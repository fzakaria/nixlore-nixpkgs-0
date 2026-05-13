From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 09:47:39 +0000
Message-ID: <519627.c4439605707@nixpkgs.nixlore.dev>
In-Reply-To: <519627@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627#issuecomment-4439605707
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up on the lockfile change: using \${src}/Cargo.lock\ caused Linux eval to fail under restricted evaluation because it tries to read the fetched source during eval. I kept the copied \Cargo.lock\ removed and switched the package to \cargoHash\; Cargo still uses the upstream \Cargo.lock\ from the fetched source during the build/vendor phase, without requiring eval-time source realization.
