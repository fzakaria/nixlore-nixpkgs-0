From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Tue, 16 Sep 2025 14:30:36 +0000
Message-ID: <443134.c3299042833@nixpkgs.nixlore.dev>
In-Reply-To: <443134@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#issuecomment-3299042833
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the reason i am doing this because if we introduce records we need to think about the difference:

```
     open submodule of type "freeformType"
     x: submoduleType = {
         foo: bool,
         [key]: str
      };
      freeformType := {
         [key]: str
      }; # MUST extend an attrsOf type. because:
      submoduleType := freeformType & {
         foo: bool
      }

     open record with additional key value pairs; where the value has type "wildcardType"
     x: recordType = {
      foo: bool
      [key]: wildcardType
    }

    wildcardType = str; # can be any type, since it applies only to the value side.
```

- Submodule: Openness applies to the entire object type, which must extend an attrsOf type.
- Record: Openness applies only to additional entries, where each value has a uniform wildcardType.

i think its fine to accept this PR as is, just keep possible grammar alignment in the back of our heads.
