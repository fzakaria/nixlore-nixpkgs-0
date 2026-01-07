From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betteralign: init at 0.8.3
Date: Wed, 07 Jan 2026 15:55:58 +0000
Message-ID: <469257.c3719556380@nixpkgs.nixlore.dev>
In-Reply-To: <469257@nixpkgs.nixlore.dev>
References: <469257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469257#issuecomment-3719556380
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check ofborg failure:

```
Running phase: checkPhase
--- FAIL: TestApply (0.49s)
    betteralign_test.go:84: assertion failed: 
        --- expected
        +++ actual
        @@ -7,6 +7,6 @@
         
         type·PointerBad·struct·{·//·want·"struct·with·8008·pointer·bytes·could·be·8"
        +▷buf·[1000]uintptr
         ▷P···*int
        -▷buf·[1000]uintptr
         }
         
        @@ -23,27 +23,27 @@
         
         type·PointerSortaBad·struct·{·//·want·"struct·with·32·pointer·bytes·could·be·24"
        +▷a·struct·{
        +▷▷p·*int
        +▷▷q·[2]uintptr
        +▷}
         ▷b·struct·{
         ▷▷p·*int
         ▷▷q·uintptr
         ▷}
        -▷a·struct·{
        -▷▷p·*int
        -▷▷q·[2]uintptr
        -▷}
         }
         
         type·MultiField·struct·{·//·want·"struct·of·size·40·could·be·24"
        -▷_······[0]func()
        +▷b······bool
         ▷i1,·i2·int
         ▷a3·····[3]bool
        -▷b······bool
        +▷_······[0]func()
         }
         
         type·Issue43233·struct·{·//·want·"struct·with·88·pointer·bytes·could·be·80"
        +▷AllowedEvents·[]*string·//·allowed·events
        +▷BlockedEvents·[]*string·//·blocked·events
         ▷APIVersion····string····`mapstructure:"api_version"`
         ▷BaseURL·······string····`mapstructure:"base_url"`
         ▷AccessToken···string····`mapstructure:"access_token"`
        -▷AllowedEvents·[]*string·//·allowed·events
        -▷BlockedEvents·[]*string·//·blocked·events
         }
         
        
        
        You can run 'go test . -update' to automatically update testdata/src/a/a_amd64.go.golden to the new expected value.'
        
FAIL
FAIL    github.com/dkorunic/betteralign 1.849s
FAIL
```

on aarch64-darwin and aarch64-linux.

x86_64-darwin failure can be ignored. It's because the ofborg platform isn't updated.

Generally speaking, if you have not resolved ofborg failure, then we'll assume your PR is still in WIP and you know that.
