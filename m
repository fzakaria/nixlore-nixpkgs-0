From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] casacore,casacpp: fix build on darwin
Date: Wed, 20 May 2026 05:46:38 +0000
Message-ID: <522111.c4494911449@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111#issuecomment-4494911449
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see it here:
https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/26135153360/job/76868662391

After digging a little, I found two errors:
```text
error: call to implicitly-deleted copy constructor of 'std::unique_ptr<vi::VisibilityIterator2>'
error: object of type 'std::unique_ptr<vi::VisibilityIterator2>' cannot be assigned because its copy assignment operator is implicitly deleted
```
The `casacpp` failure doesn’t seem to be caused directly by `casacore`. The actual errors appear to be in CASA’s `Vi2DataProvider.h`.
