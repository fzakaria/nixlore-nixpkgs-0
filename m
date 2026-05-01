From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .gitattributes: update lock file attributes
Date: Fri, 01 May 2026 11:50:10 +0000
Message-ID: <515379.c4359139932@nixpkgs.nixlore.dev>
In-Reply-To: <515379@nixpkgs.nixlore.dev>
References: <515379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515379#issuecomment-4359139932
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that linguist is already aware about most of the generated files, such as `yarn.lock`, `package-lock.json`, `Cargo.lock`, `Gemfile.lock`, `composer.lock`

- `github-linguit` test suite: https://github.com/github-linguist/linguist/blob/917e8405bff895642ed7bbd718658b4cdd23df5e/test/test_file_blob.rb 
- https://github.com/github-linguist/linguist/pull/4100

So accounting for this, i think we can reduce to the following:
```
**/yarn.nix linguist-generated
pkgs/build-support/rust/**/Cargo.lock -linguist-generated
**/gemset.nix linguist-generated
**/deps.nix linguist-generated
```
