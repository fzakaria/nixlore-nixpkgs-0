From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Tue, 10 Feb 2026 11:21:12 +0000
Message-ID: <485978.c3876997778@nixpkgs.nixlore.dev>
In-Reply-To: <485978@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#issuecomment-3876997778
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't find a way to get it working with `autoPatchelfHook`, so I switched to manual `patchelf` usage. Problem seems to be that some binaries/libraries contain `$ORIGIN` references to include files from the provided .bundle dir which get stripped away. By using `--add-rpath` instead of `--set-rpath` it now worked successfully started on our CUDA server. There are still errors for the Vulkan backend though. Don't know if its due to some packaging error or simply because the server I tested it on doesn't have an AMD GPU.
