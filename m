From: "ErmitaVulpe" <ErmitaVulpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Thu, 27 Aug 2026 13:27:30 +0000
Message-ID: <488785.c5439817772@nixpkgs.nixlore.dev>
In-Reply-To: <488785@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#issuecomment-5439817772
X-GitHub-Login: ErmitaVulpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn good catch. I didn't look into the resulting bin dir. It turns out that that `go` executable is related to the browser extension. I added `subPackages = [ "." ];` to build just the cmd, and got rid of the `writableTmpDirAsHomeHook` since it was the extensions tests that required it. I assume this is also true for the local server?
