From: "SandroHc" <SandroHc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Tue, 28 Jul 2026 05:17:20 +0000
Message-ID: <530702.c5100257274@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-5100257274
X-GitHub-Login: SandroHc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that the crash no longer occurs with #546530! Cycles rendering now works in both GPU and CPU+OSL mode.

Blender crashes at startup after ~~importing the Blender 5.1 preferences~~ enabling the Vulkan backend and restarting the application. If this is happening to you, ~~delete `~/.config/blender/5.2/config/userpref.blend`~~ start with `blender --gpu-backend opengl` then revert back to the OpenGL backend in the preferences.

Testing steps
```
$ nix run 'nixpkgs#nixpkgs-review' -- pr 546530 --pkgs pkgsRocm.blender
(...)
$ rm ~/.config/blender/5.2/config/userpref.blend
$ /nix/store/6mzcy7m8h7m4djzkn52s4s0bxv7kd3xr-blender-5.2.0/bin/blender
```
Build logs:
[pkgsRocm.blender-x86_64-linux.log](https://github.com/user-attachments/files/30444149/pkgsRocm.blender-x86_64-linux.log)

https://github.com/user-attachments/assets/b82bd11d-6280-4256-89d1-b48fb62ae710

https://github.com/user-attachments/assets/cac57f13-3195-427c-8fd8-945e5c03ea38

https://github.com/user-attachments/assets/de31069b-dcbd-4115-b946-0a0b29e7467d
