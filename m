From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Sat, 18 Jul 2026 20:20:28 +0000
Message-ID: <455683.r4729236797@nixpkgs.nixlore.dev>
In-Reply-To: <455683@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#pullrequestreview-4729236797
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It builds but segfaults on my machine:

```
[info]: Selected device Apple M2 Pro (G14S B1)
Validation Error: [ VUID-VkDeviceCreateInfo-enabledLayerCount-12384 ] | MessageID = 0x5aab58fb
vkCreateDevice(): pCreateInfo->enabledLayerCount is 1 (not zero).
Device Layers have never worked since Vulkan 1.0 and only Instance Layers should be used instead: https://docs.vulkan.org/spec/latest/appendices/legacy.html#legacy-devicelayers.
The Vulkan spec states: enabledLayerCount must be 0 (https://docs.vulkan.org/spec/latest/chapters/devsandqueues.html#VUID-VkDeviceCreateInfo-enabledLayerCount-12384)
Objects: 1
    [0] VkPhysicalDevice 0x2bb44eb0

Segmentation fault at address 0x0
???:?:?: 0x0 in ??? (???)
Unwind error at address `???:0x0` (unwind info unavailable), remaining frames may be incorrect
```
