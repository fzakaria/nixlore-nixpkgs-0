From: "pretentiousUsername" <pretentiousUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: 3.13.1 -> 3.14.1
Date: Mon, 08 Jun 2026 15:51:53 +0000
Message-ID: <527684.c4650794206@nixpkgs.nixlore.dev>
In-Reply-To: <527684@nixpkgs.nixlore.dev>
References: <527684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527684#issuecomment-4650794206
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passed nixpkgs-review for me. I've had this on startup
>
> ```
> compile done
> localhost : setting clientID to 0.
> internal : setting clientID to 0.
> Class tree inited in 0.03 seconds
> ERROR: Class not defined.
>   in interpreted text
>   line 18 char 25:
> 
>           ~dirt = SuperDirt(2, s); // two output channels, increase if you want to pan across more channels
>                            
>           ~dirt.loadSoundFiles;   // load samples (path containing a wildcard can be passed in)
> -----------------------------------
> ```
>
> I've done a `rm -rf /home/teto/.local/share/SuperCollider/Extensions` previous to that command. I also dont have any sound. I am not knowledgeable enough to know if it's due to cached files on my machine ? I've had all sorts of issues using that software though I was able to make it work in the end. I just booted it for this PR. If it works on your machine I am ok with merging

SC seems to work well on my machine. I ran the following commands and got sound out from `sclang`:
```
sc3> s.boot;
sc3> y = {SinOsc.ar(440)};
-> a Function
sc3> y.play();
-> Synth('temp__0' : 1000)
sc3> s.quit;
server 'localhost' disconnected shared memory interface
'/quit' message sent to server 'localhost'.
-> localhost
sc3> Server 'localhost' exited with exit code 0.

sc3> 0.exit;
-> 0
main: waiting for input thread to join...
sc3> main: quitting...
cleaning up OSC
```
If you deleted all of your extensions, you may have had SuperDirt in there, and then something is calling [SuperDirt](https://codeberg.org/musikinformatik/SuperDirt)—maybe a custom [startup file](https://doc.sccode.org/Reference/StartupFile.html)—which would have been in your extensions directory. SC just flat-out does not start when there's an error like that. You could probably get it running again by installing SuperDirt back into your extension directory.

Much like with the language, errors in either the startup file or a piece of code in the extensions directory will prevent the server from booting. When booting the server, are you using a real-time kernel? If you aren't, you could try using [musnix](https://github.com/musnix/musnix) if you feel like putting another channel in your system configuration; SC tends to complain if you aren't. If you don't have JACK enabled, that could also be the culprit. (Sorry if that was a laundry-list of stuff, I'm just trying to be thorough.)
