From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 26 May 2026 05:57:35 +0000
Message-ID: <521460.c4540788480@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#issuecomment-4540788480
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I used the appimage instead of the source because when trying to package it from source (it's a yarn package) I kept running into issues of hashes being incorrect for a required dependancy, which at least to seem after digging through things seemed to be stemming from the yarn.lock file of the available source code and the dependancy it was fetching, in which it didnt seem that there was anything I personally would've been able to do about it without directly modifying the source code instead of fetching it, which wasn't feasible from what I understood.
> 
> Do you still have the logs for that? We only want to use prebuilt binaries if really necessary.

Did some work before bed, i was able to get it to fetch required yarn dependancies, but during buildtime nextron/electron-builder keeps trying to fetch electron and failing due to the sandbox. I tried doing what the podman desktop package did since it apparently uses a similar build process, but no dice. It still attempts to fetch electron even when explicitly told to not with an environment variable and is provided electron from the electron package.
