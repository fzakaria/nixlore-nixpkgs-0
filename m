From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-insults: init at unstable-2025-12-19
Date: Tue, 27 Oct 2026 20:02:46 +0000
Message-ID: <472403.c6452264700@nixpkgs.nixlore.dev>
In-Reply-To: <472403@nixpkgs.nixlore.dev>
References: <472403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472403#issuecomment-6452264700
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I've had this in my config since I opened the PR to test:

```
    security.pam.services.sudo.rules.auth.insults = {
      order = 12300;
      control = "optional";
      modulePath = "${pkgs.pam-insults}/lib/security/pam_insults.so";
      args = [ "type=unhinged" ];
    };
```

Though I think you can probably skip the order attribute. I added that because I had users opt out of the insults, and the opt-out rule had to be higher priority.
