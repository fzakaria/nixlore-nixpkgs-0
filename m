From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris-free: Can't update games
Date: Tue, 18 Nov 2025 07:16:22 +0000
Message-ID: <446027.c3545809963@nixpkgs.nixlore.dev>
In-Reply-To: <446027@nixpkgs.nixlore.dev>
References: <446027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446027#issuecomment-3545809963
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll later also give it try using lutris-free as well and look what are the differences between them. Maybe it's related to the way Lutris tries to get the updates, making this issue a Lutris bug and not a package difference. I'll let you guys know as soon as I get the change to look over this.

In the meantime, probably a bug for the 'no update / dlc found' exception should be created for the upstream Lutris (if it doesn't exist one already). That message is really confusing and, because of the stack trace, it leads you to think it's a application issue when the behavior is completely normal and expected.

Also, the vulkaninfo issue where the Lutris application manually tries to create it's own execution environment needs to be discussed with the upstream team. That behavior should be left to the operating system to decide what icd's are present on the machine. Technically, we can fake it in our Lutris FSH to also bring all icd's there so that the application finds them (we are doing this already with the Steam FSH), but in my opinion, that's not the correct approach and solution. I'll try bringing these issues in the upstream ticket and see what can be done about this.
