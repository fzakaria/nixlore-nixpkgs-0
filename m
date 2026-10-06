From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/actual: services.actual.settings.port keeps port 3000
Date: Tue, 06 Oct 2026 20:41:07 +0000
Message-ID: <570141.c6025053400@nixpkgs.nixlore.dev>
In-Reply-To: <570141@nixpkgs.nixlore.dev>
References: <570141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570141#issuecomment-6025053400
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oddlama @PatrickDaG thanks you guys were right.

> How do you see that? Just opening them in the browser?

I opened the dev tools in the browser and selected "disable cache" and reloaded the page. Even after a restart of the pc i got greeted with the actual login page instead of the website i wanted to host on this port.

> Can you try curling the endpoint

curl didn't work.

> or using nmap to scan if the port is actually open

nmap didn't show the port 3000 open

I downloaded chromium and it showed "localhost refused to connect" (which should be correct) instead of the actual page.

I needed to clear the the cookies and site data for firefox to work again.

I was able to recreate the issue with chromium where the inspection tool with disabled cache also shows wrong successful get requests. (At least chrome shows a warning that the headers are fake, firefox didn't do this.)

https://github.com/user-attachments/assets/44430081-7d0d-4686-a766-c8b78083f1e4

My guess is that actual gets saved in the browser as a PWA and even if i disable the cache for Network requests it gets the data from another storage of the browser that isn't counted as cache and looks like a normal get request in the network tab.

How to recreate the issue:
1.
```  
services.actual = {
    enable = true;
    settings.port = 3000;
    openFirewall = false;
  };
```
2. `nixos-rebuild switch`
3. open http://localhost:3000/ in a browser. (Create password/ login)
4. change port
```  
services.actual = {
    enable = true;
    settings.port = 50000;
    openFirewall = false;
  };
```
5. `nixos-rebuild switch`
6. see that even if you reload the old http://localhost:3000/ with disabled network cache it still gets displayed.
