From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 3.0.2 -> 3.1.2
Date: Tue, 26 Aug 2025 15:40:15 +0000
Message-ID: <437155.r3156255203@nixpkgs.nixlore.dev>
In-Reply-To: <437155@nixpkgs.nixlore.dev>
References: <437155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437155#pullrequestreview-3156255203
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why the yarn dependencies didn't get a hash update, but looking at my build log there's something fishy happening with the version of the package:

```
Successfully built mealie-3.1.1-py3-none-any.whl
```

---

EDIT: ah, it's because https://github.com/mealie-recipes/mealie/commit/aa164424d3171dcfb2f9d51eecdba0f62586a191 is applied _after_ the tagged release. Hence the tagged release is still marked as the previous version in `pyproject.toml` (and `frontend/package.json`)...
