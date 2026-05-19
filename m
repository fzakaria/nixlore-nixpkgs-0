From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Tue, 19 May 2026 21:03:57 +0000
Message-ID: <513745.c4492027419@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4492027419
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that
- setting `__metadata.version = 9` in yarn.lock is necessary at bare minimum
  - this could be done e.g. in src.postFetch like this:
    `sed -i '/__metadata/{n;s/version: 8$/version: 9/;}' $out/yarn.lock`
    (makes things easier for update scripts calling `yarn-berry-fetcher prefetch`)
- unsetting yarnPath in .yarnrc.yml may not be necessary, at least it causes no error with the above change in my testing. Doing this with a static patch causes breakage in my case, because upstream changed the yarn version (still <4.14 though)
- enableScripts can be set via env YARN_ENABLE_SCRIPTS instead
- approvedGitRepositories cannot, but should cause obvious errors for packages that would actually need it

So this could be done in a less breaking way. I don't know if a follow up PR would be sensible, but in any case I think the maintainers of all affected packages should be notified to check if any update scripts were broken.
