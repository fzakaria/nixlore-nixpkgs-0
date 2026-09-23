From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Wed, 23 Sep 2026 21:53:56 +0000
Message-ID: <469112.c5803582178@nixpkgs.nixlore.dev>
In-Reply-To: <469112@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#issuecomment-5803582178
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed. for some usages, globbing for the drives is not enough. 
this has been useful for hddfancontrol, where you may have eg, a separate sata bay and separate scsi drive bay, both with different/separate fans. using the drive ids or the sd* location is not practical, as they can change, but the interface type (ata/scsci) will not.

this worked fine in the hddfancontrol module, but the hddtemp module was escaping the find, so i modified it to allow it also.

from the linked issue, which was raised by someone else, i am guessing that i have not been the only one who has been doing this. (and it has been very effective)

could we revert the escape of the disk arg so this is possible again?
